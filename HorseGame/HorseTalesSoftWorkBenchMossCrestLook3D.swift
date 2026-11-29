import SceneKit
import UIKit

/// Soft HT SoftWorkBenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWorkBenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYKBlooms(on: root)
        addCYKStems(on: root)
        addCYKLeaves(on: root)
        addCYKBees(on: root)
        addCYKDew(on: root)
        addCYKGrass(on: root)
        addCYKButterfly(on: root)
        addCYKStone(on: root)
        addCYKSoil(on: root)
        addCYKCloth(on: root)
        addCYKBase(on: root)
        addCYKShadow(on: root)
        polishSoftWorkBenchMossCrestMaterials(on: root)
    }

    private static func addCYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWorkBenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYKStems(on root: SCNNode) {
        if root.childNode(withName: "htCYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWorkBenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWorkBenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYKBees(on root: SCNNode) {
        if root.childNode(withName: "htCYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWorkBenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYKDew(on root: SCNNode) {
        if root.childNode(withName: "htCYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWorkBenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWorkBenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWorkBenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYKStone(on root: SCNNode) {
        if root.childNode(withName: "htCYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWorkBenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkBenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkBenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYKBase(on root: SCNNode) {
        if root.childNode(withName: "htCYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkBenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkBenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWorkBenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
