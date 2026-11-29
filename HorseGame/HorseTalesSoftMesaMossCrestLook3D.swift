import SceneKit
import UIKit

/// Soft HT SoftMesaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMesaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCufBlooms(on: root)
        addCufStems(on: root)
        addCufLeaves(on: root)
        addCufBees(on: root)
        addCufDew(on: root)
        addCufGrass(on: root)
        addCufButterfly(on: root)
        addCufStone(on: root)
        addCufSoil(on: root)
        addCufCloth(on: root)
        addCufBase(on: root)
        addCufShadow(on: root)
        polishSoftMesaMossCrestMaterials(on: root)
    }

    private static func addCufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMesaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCufStems(on root: SCNNode) {
        if root.childNode(withName: "htCufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMesaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMesaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCufBees(on root: SCNNode) {
        if root.childNode(withName: "htCufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMesaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCufDew(on root: SCNNode) {
        if root.childNode(withName: "htCufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMesaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCufGrass(on root: SCNNode) {
        if root.childNode(withName: "htCufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMesaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMesaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCufStone(on root: SCNNode) {
        if root.childNode(withName: "htCufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMesaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCufSoil(on root: SCNNode) {
        if root.childNode(withName: "htCufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMesaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCufCloth(on root: SCNNode) {
        if root.childNode(withName: "htCufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMesaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCufBase(on root: SCNNode) {
        if root.childNode(withName: "htCufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMesaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCufShadow(on root: SCNNode) {
        if root.childNode(withName: "htCufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCufShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMesaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMesaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
