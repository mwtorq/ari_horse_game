import SceneKit
import UIKit

/// Soft HT SoftStrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHtiBlooms(on: root)
        addHtiStems(on: root)
        addHtiLeaves(on: root)
        addHtiBees(on: root)
        addHtiDew(on: root)
        addHtiGrass(on: root)
        addHtiButterfly(on: root)
        addHtiStone(on: root)
        addHtiSoil(on: root)
        addHtiCloth(on: root)
        addHtiBase(on: root)
        addHtiShadow(on: root)
        polishSoftStrawMossCrestMaterials(on: root)
    }

    private static func addHtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtiStems(on root: SCNNode) {
        if root.childNode(withName: "htHtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHtiBees(on root: SCNNode) {
        if root.childNode(withName: "htHtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtiDew(on root: SCNNode) {
        if root.childNode(withName: "htHtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htHtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtiStone(on root: SCNNode) {
        if root.childNode(withName: "htHtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htHtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htHtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtiBase(on root: SCNNode) {
        if root.childNode(withName: "htHtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htHtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
