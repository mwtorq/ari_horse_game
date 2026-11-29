import SceneKit
import UIKit

/// Soft HT SoftPumpkinPatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinPatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJneBlooms(on: root)
        addJneStems(on: root)
        addJneLeaves(on: root)
        addJneBees(on: root)
        addJneDew(on: root)
        addJneGrass(on: root)
        addJneButterfly(on: root)
        addJneStone(on: root)
        addJneSoil(on: root)
        addJneCloth(on: root)
        addJneBase(on: root)
        addJneShadow(on: root)
        polishSoftPumpkinPatchMossCrestMaterials(on: root)
    }

    private static func addJneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinPatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJneStems(on root: SCNNode) {
        if root.childNode(withName: "htJneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinPatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinPatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJneBees(on root: SCNNode) {
        if root.childNode(withName: "htJneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinPatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJneDew(on root: SCNNode) {
        if root.childNode(withName: "htJneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinPatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJneGrass(on root: SCNNode) {
        if root.childNode(withName: "htJneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinPatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinPatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJneStone(on root: SCNNode) {
        if root.childNode(withName: "htJneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinPatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJneSoil(on root: SCNNode) {
        if root.childNode(withName: "htJneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinPatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJneCloth(on root: SCNNode) {
        if root.childNode(withName: "htJneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinPatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJneBase(on root: SCNNode) {
        if root.childNode(withName: "htJneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinPatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJneShadow(on root: SCNNode) {
        if root.childNode(withName: "htJneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJneShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinPatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinPatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
