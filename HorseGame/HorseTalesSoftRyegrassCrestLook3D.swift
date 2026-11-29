import SceneKit
import UIKit

/// Soft HT SoftRyegrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRyegrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRygBlooms(on: root)
        addRygStems(on: root)
        addRygLeaves(on: root)
        addRygBees(on: root)
        addRygDew(on: root)
        addRygGrass(on: root)
        addRygButterfly(on: root)
        addRygStone(on: root)
        addRygSoil(on: root)
        addRygCloth(on: root)
        addRygBase(on: root)
        addRygShadow(on: root)
        polishSoftRyegrassCrestMaterials(on: root)
    }

    private static func addRygBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRygBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRyegrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRygStems(on root: SCNNode) {
        if root.childNode(withName: "htRygStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRyegrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRygLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRygLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRyegrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRygBees(on root: SCNNode) {
        if root.childNode(withName: "htRygBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRyegrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRygDew(on root: SCNNode) {
        if root.childNode(withName: "htRygDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRyegrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRygGrass(on root: SCNNode) {
        if root.childNode(withName: "htRygGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRyegrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRygButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRygButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRyegrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRygStone(on root: SCNNode) {
        if root.childNode(withName: "htRygStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRyegrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRygSoil(on root: SCNNode) {
        if root.childNode(withName: "htRygSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRygCloth(on root: SCNNode) {
        if root.childNode(withName: "htRygCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRygBase(on root: SCNNode) {
        if root.childNode(withName: "htRygBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRygShadow(on root: SCNNode) {
        if root.childNode(withName: "htRygShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRygShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRyegrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRyegrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
