import SceneKit
import UIKit

/// Soft HT SoftNailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTtiBlooms(on: root)
        addTtiStems(on: root)
        addTtiLeaves(on: root)
        addTtiBees(on: root)
        addTtiDew(on: root)
        addTtiGrass(on: root)
        addTtiButterfly(on: root)
        addTtiStone(on: root)
        addTtiSoil(on: root)
        addTtiCloth(on: root)
        addTtiBase(on: root)
        addTtiShadow(on: root)
        polishSoftNailMossCrestMaterials(on: root)
    }

    private static func addTtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTtiStems(on root: SCNNode) {
        if root.childNode(withName: "htTtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTtiBees(on root: SCNNode) {
        if root.childNode(withName: "htTtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTtiDew(on root: SCNNode) {
        if root.childNode(withName: "htTtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTtiStone(on root: SCNNode) {
        if root.childNode(withName: "htTtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTtiBase(on root: SCNNode) {
        if root.childNode(withName: "htTtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
