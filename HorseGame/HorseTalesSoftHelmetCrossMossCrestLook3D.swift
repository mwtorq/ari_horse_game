import SceneKit
import UIKit

/// Soft HT SoftHelmetCrossMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetCrossMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKKBlooms(on: root)
        addFKKStems(on: root)
        addFKKLeaves(on: root)
        addFKKBees(on: root)
        addFKKDew(on: root)
        addFKKGrass(on: root)
        addFKKButterfly(on: root)
        addFKKStone(on: root)
        addFKKSoil(on: root)
        addFKKCloth(on: root)
        addFKKBase(on: root)
        addFKKShadow(on: root)
        polishSoftHelmetCrossMossCrestMaterials(on: root)
    }

    private static func addFKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetCrossMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKKStems(on root: SCNNode) {
        if root.childNode(withName: "htFKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetCrossMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetCrossMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKKBees(on root: SCNNode) {
        if root.childNode(withName: "htFKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetCrossMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKKDew(on root: SCNNode) {
        if root.childNode(withName: "htFKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetCrossMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetCrossMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetCrossMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKKStone(on root: SCNNode) {
        if root.childNode(withName: "htFKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetCrossMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetCrossMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetCrossMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKKBase(on root: SCNNode) {
        if root.childNode(withName: "htFKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetCrossMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHelmetCrossMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetCrossMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
