import SceneKit
import UIKit

/// Soft HT SoftDeerhornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeerhornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFanBlooms(on: root)
        addFanStems(on: root)
        addFanLeaves(on: root)
        addFanBees(on: root)
        addFanDew(on: root)
        addFanGrass(on: root)
        addFanButterfly(on: root)
        addFanStone(on: root)
        addFanSoil(on: root)
        addFanCloth(on: root)
        addFanBase(on: root)
        addFanShadow(on: root)
        polishSoftDeerhornCrestMaterials(on: root)
    }

    private static func addFanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeerhornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFanStems(on root: SCNNode) {
        if root.childNode(withName: "htFanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeerhornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeerhornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFanBees(on root: SCNNode) {
        if root.childNode(withName: "htFanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeerhornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFanDew(on root: SCNNode) {
        if root.childNode(withName: "htFanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeerhornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFanGrass(on root: SCNNode) {
        if root.childNode(withName: "htFanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeerhornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeerhornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFanStone(on root: SCNNode) {
        if root.childNode(withName: "htFanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeerhornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFanSoil(on root: SCNNode) {
        if root.childNode(withName: "htFanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeerhornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFanCloth(on root: SCNNode) {
        if root.childNode(withName: "htFanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeerhornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFanBase(on root: SCNNode) {
        if root.childNode(withName: "htFanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeerhornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFanShadow(on root: SCNNode) {
        if root.childNode(withName: "htFanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFanShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDeerhornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeerhornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
