import SceneKit
import UIKit

/// Soft HT SoftEmeryWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmeryWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEKBlooms(on: root)
        addCEKStems(on: root)
        addCEKLeaves(on: root)
        addCEKBees(on: root)
        addCEKDew(on: root)
        addCEKGrass(on: root)
        addCEKButterfly(on: root)
        addCEKStone(on: root)
        addCEKSoil(on: root)
        addCEKCloth(on: root)
        addCEKBase(on: root)
        addCEKShadow(on: root)
        polishSoftEmeryWheelMossCrestMaterials(on: root)
    }

    private static func addCEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmeryWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEKStems(on root: SCNNode) {
        if root.childNode(withName: "htCEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmeryWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmeryWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEKBees(on root: SCNNode) {
        if root.childNode(withName: "htCEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmeryWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEKDew(on root: SCNNode) {
        if root.childNode(withName: "htCEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmeryWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmeryWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmeryWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEKStone(on root: SCNNode) {
        if root.childNode(withName: "htCEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmeryWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEKBase(on root: SCNNode) {
        if root.childNode(withName: "htCEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmeryWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmeryWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
