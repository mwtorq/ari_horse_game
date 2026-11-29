import SceneKit
import UIKit

/// Soft HT SoftRollBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSKBlooms(on: root)
        addJSKStems(on: root)
        addJSKLeaves(on: root)
        addJSKBees(on: root)
        addJSKDew(on: root)
        addJSKGrass(on: root)
        addJSKButterfly(on: root)
        addJSKStone(on: root)
        addJSKSoil(on: root)
        addJSKCloth(on: root)
        addJSKBase(on: root)
        addJSKShadow(on: root)
        polishSoftRollBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSKStems(on root: SCNNode) {
        if root.childNode(withName: "htJSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSKBees(on root: SCNNode) {
        if root.childNode(withName: "htJSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSKDew(on root: SCNNode) {
        if root.childNode(withName: "htJSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSKStone(on root: SCNNode) {
        if root.childNode(withName: "htJSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSKBase(on root: SCNNode) {
        if root.childNode(withName: "htJSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
