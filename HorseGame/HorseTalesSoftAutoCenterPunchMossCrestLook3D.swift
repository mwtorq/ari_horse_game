import SceneKit
import UIKit

/// Soft HT SoftAutoCenterPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutoCenterPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBIBlooms(on: root)
        addDBIStems(on: root)
        addDBILeaves(on: root)
        addDBIBees(on: root)
        addDBIDew(on: root)
        addDBIGrass(on: root)
        addDBIButterfly(on: root)
        addDBIStone(on: root)
        addDBISoil(on: root)
        addDBICloth(on: root)
        addDBIBase(on: root)
        addDBIShadow(on: root)
        polishSoftAutoCenterPunchMossCrestMaterials(on: root)
    }

    private static func addDBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutoCenterPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBIStems(on root: SCNNode) {
        if root.childNode(withName: "htDBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutoCenterPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutoCenterPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBIBees(on root: SCNNode) {
        if root.childNode(withName: "htDBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutoCenterPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBIDew(on root: SCNNode) {
        if root.childNode(withName: "htDBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutoCenterPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutoCenterPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutoCenterPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBIStone(on root: SCNNode) {
        if root.childNode(withName: "htDBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutoCenterPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBISoil(on root: SCNNode) {
        if root.childNode(withName: "htDBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAutoCenterPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBICloth(on root: SCNNode) {
        if root.childNode(withName: "htDBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAutoCenterPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBIBase(on root: SCNNode) {
        if root.childNode(withName: "htDBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAutoCenterPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAutoCenterPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutoCenterPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
