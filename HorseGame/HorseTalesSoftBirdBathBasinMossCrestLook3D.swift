import SceneKit
import UIKit

/// Soft HT SoftBirdBathBasinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdBathBasinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSPBlooms(on: root)
        addDSPStems(on: root)
        addDSPLeaves(on: root)
        addDSPBees(on: root)
        addDSPDew(on: root)
        addDSPGrass(on: root)
        addDSPButterfly(on: root)
        addDSPStone(on: root)
        addDSPSoil(on: root)
        addDSPCloth(on: root)
        addDSPBase(on: root)
        addDSPShadow(on: root)
        polishSoftBirdBathBasinMossCrestMaterials(on: root)
    }

    private static func addDSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdBathBasinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSPStems(on root: SCNNode) {
        if root.childNode(withName: "htDSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdBathBasinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdBathBasinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSPBees(on root: SCNNode) {
        if root.childNode(withName: "htDSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdBathBasinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSPDew(on root: SCNNode) {
        if root.childNode(withName: "htDSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdBathBasinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdBathBasinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdBathBasinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSPStone(on root: SCNNode) {
        if root.childNode(withName: "htDSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdBathBasinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathBasinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathBasinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSPBase(on root: SCNNode) {
        if root.childNode(withName: "htDSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathBasinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathBasinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdBathBasinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
