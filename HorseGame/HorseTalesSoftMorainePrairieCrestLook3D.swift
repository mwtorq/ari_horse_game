import SceneKit
import UIKit

/// Soft HT SoftMorainePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorainePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMoxBlooms(on: root)
        addMoxStems(on: root)
        addMoxLeaves(on: root)
        addMoxBees(on: root)
        addMoxDew(on: root)
        addMoxGrass(on: root)
        addMoxButterfly(on: root)
        addMoxStone(on: root)
        addMoxSoil(on: root)
        addMoxCloth(on: root)
        addMoxBase(on: root)
        addMoxShadow(on: root)
        polishSoftMorainePrairieCrestMaterials(on: root)
    }

    private static func addMoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorainePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMoxStems(on root: SCNNode) {
        if root.childNode(withName: "htMoxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorainePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorainePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMoxBees(on root: SCNNode) {
        if root.childNode(withName: "htMoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorainePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMoxDew(on root: SCNNode) {
        if root.childNode(withName: "htMoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorainePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorainePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorainePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMoxStone(on root: SCNNode) {
        if root.childNode(withName: "htMoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorainePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorainePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorainePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMoxBase(on root: SCNNode) {
        if root.childNode(withName: "htMoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorainePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMorainePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorainePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
