import SceneKit
import UIKit

/// Soft HT SoftUmbilicateCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUmbilicateCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYewBlooms(on: root)
        addYewStems(on: root)
        addYewLeaves(on: root)
        addYewBees(on: root)
        addYewDew(on: root)
        addYewGrass(on: root)
        addYewButterfly(on: root)
        addYewStone(on: root)
        addYewSoil(on: root)
        addYewCloth(on: root)
        addYewBase(on: root)
        addYewShadow(on: root)
        polishSoftUmbilicateCrestMaterials(on: root)
    }

    private static func addYewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softUmbilicateCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYewStems(on root: SCNNode) {
        if root.childNode(withName: "htYewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softUmbilicateCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softUmbilicateCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYewBees(on root: SCNNode) {
        if root.childNode(withName: "htYewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softUmbilicateCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYewDew(on root: SCNNode) {
        if root.childNode(withName: "htYewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softUmbilicateCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYewGrass(on root: SCNNode) {
        if root.childNode(withName: "htYewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softUmbilicateCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softUmbilicateCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYewStone(on root: SCNNode) {
        if root.childNode(withName: "htYewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softUmbilicateCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYewSoil(on root: SCNNode) {
        if root.childNode(withName: "htYewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUmbilicateCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYewCloth(on root: SCNNode) {
        if root.childNode(withName: "htYewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUmbilicateCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYewBase(on root: SCNNode) {
        if root.childNode(withName: "htYewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUmbilicateCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYewShadow(on root: SCNNode) {
        if root.childNode(withName: "htYewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYewShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUmbilicateCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUmbilicateCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
