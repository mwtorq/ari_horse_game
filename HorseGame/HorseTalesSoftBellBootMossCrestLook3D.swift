import SceneKit
import UIKit

/// Soft HT SoftBellBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTycBlooms(on: root)
        addTycStems(on: root)
        addTycLeaves(on: root)
        addTycBees(on: root)
        addTycDew(on: root)
        addTycGrass(on: root)
        addTycButterfly(on: root)
        addTycStone(on: root)
        addTycSoil(on: root)
        addTycCloth(on: root)
        addTycBase(on: root)
        addTycShadow(on: root)
        polishSoftBellBootMossCrestMaterials(on: root)
    }

    private static func addTycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTycStems(on root: SCNNode) {
        if root.childNode(withName: "htTycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTycBees(on root: SCNNode) {
        if root.childNode(withName: "htTycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTycDew(on root: SCNNode) {
        if root.childNode(withName: "htTycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTycGrass(on root: SCNNode) {
        if root.childNode(withName: "htTycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTycStone(on root: SCNNode) {
        if root.childNode(withName: "htTycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTycSoil(on root: SCNNode) {
        if root.childNode(withName: "htTycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTycCloth(on root: SCNNode) {
        if root.childNode(withName: "htTycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTycBase(on root: SCNNode) {
        if root.childNode(withName: "htTycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTycShadow(on root: SCNNode) {
        if root.childNode(withName: "htTycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTycShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
