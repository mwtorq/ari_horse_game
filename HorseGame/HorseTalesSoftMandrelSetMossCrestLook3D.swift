import SceneKit
import UIKit

/// Soft HT SoftMandrelSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMandrelSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELABlooms(on: root)
        addELAStems(on: root)
        addELALeaves(on: root)
        addELABees(on: root)
        addELADew(on: root)
        addELAGrass(on: root)
        addELAButterfly(on: root)
        addELAStone(on: root)
        addELASoil(on: root)
        addELACloth(on: root)
        addELABase(on: root)
        addELAShadow(on: root)
        polishSoftMandrelSetMossCrestMaterials(on: root)
    }

    private static func addELABlooms(on root: SCNNode) {
        if root.childNode(withName: "htELABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMandrelSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELAStems(on root: SCNNode) {
        if root.childNode(withName: "htELAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMandrelSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELALeaves(on root: SCNNode) {
        if root.childNode(withName: "htELALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMandrelSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELABees(on root: SCNNode) {
        if root.childNode(withName: "htELABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMandrelSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELADew(on root: SCNNode) {
        if root.childNode(withName: "htELADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMandrelSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELAGrass(on root: SCNNode) {
        if root.childNode(withName: "htELAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMandrelSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMandrelSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELAStone(on root: SCNNode) {
        if root.childNode(withName: "htELAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMandrelSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELASoil(on root: SCNNode) {
        if root.childNode(withName: "htELASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMandrelSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELACloth(on root: SCNNode) {
        if root.childNode(withName: "htELACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMandrelSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELABase(on root: SCNNode) {
        if root.childNode(withName: "htELABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMandrelSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELAShadow(on root: SCNNode) {
        if root.childNode(withName: "htELAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMandrelSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMandrelSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
