import SceneKit
import UIKit

/// Soft HT SoftEmmerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmmerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmmBlooms(on: root)
        addEmmStems(on: root)
        addEmmLeaves(on: root)
        addEmmBees(on: root)
        addEmmDew(on: root)
        addEmmGrass(on: root)
        addEmmButterfly(on: root)
        addEmmStone(on: root)
        addEmmSoil(on: root)
        addEmmCloth(on: root)
        addEmmBase(on: root)
        addEmmShadow(on: root)
        polishSoftEmmerCrestMaterials(on: root)
    }

    private static func addEmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmmerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmmStems(on root: SCNNode) {
        if root.childNode(withName: "htEmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmmerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmmerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmmBees(on root: SCNNode) {
        if root.childNode(withName: "htEmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmmerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmmDew(on root: SCNNode) {
        if root.childNode(withName: "htEmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmmerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmmerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmmerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmmStone(on root: SCNNode) {
        if root.childNode(withName: "htEmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmmerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmmBase(on root: SCNNode) {
        if root.childNode(withName: "htEmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmmerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmmerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
