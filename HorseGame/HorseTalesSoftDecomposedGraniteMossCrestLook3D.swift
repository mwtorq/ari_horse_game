import SceneKit
import UIKit

/// Soft HT SoftDecomposedGraniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDecomposedGraniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOKBlooms(on: root)
        addDOKStems(on: root)
        addDOKLeaves(on: root)
        addDOKBees(on: root)
        addDOKDew(on: root)
        addDOKGrass(on: root)
        addDOKButterfly(on: root)
        addDOKStone(on: root)
        addDOKSoil(on: root)
        addDOKCloth(on: root)
        addDOKBase(on: root)
        addDOKShadow(on: root)
        polishSoftDecomposedGraniteMossCrestMaterials(on: root)
    }

    private static func addDOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDecomposedGraniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOKStems(on root: SCNNode) {
        if root.childNode(withName: "htDOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDecomposedGraniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDecomposedGraniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOKBees(on root: SCNNode) {
        if root.childNode(withName: "htDOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDecomposedGraniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOKDew(on root: SCNNode) {
        if root.childNode(withName: "htDOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDecomposedGraniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDecomposedGraniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDecomposedGraniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOKStone(on root: SCNNode) {
        if root.childNode(withName: "htDOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDecomposedGraniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDecomposedGraniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDecomposedGraniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOKBase(on root: SCNNode) {
        if root.childNode(withName: "htDOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDecomposedGraniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDecomposedGraniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDecomposedGraniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
