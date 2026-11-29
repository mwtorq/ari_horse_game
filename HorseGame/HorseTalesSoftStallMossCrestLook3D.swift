import SceneKit
import UIKit

/// Soft HT SoftStallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJtiBlooms(on: root)
        addJtiStems(on: root)
        addJtiLeaves(on: root)
        addJtiBees(on: root)
        addJtiDew(on: root)
        addJtiGrass(on: root)
        addJtiButterfly(on: root)
        addJtiStone(on: root)
        addJtiSoil(on: root)
        addJtiCloth(on: root)
        addJtiBase(on: root)
        addJtiShadow(on: root)
        polishSoftStallMossCrestMaterials(on: root)
    }

    private static func addJtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtiStems(on root: SCNNode) {
        if root.childNode(withName: "htJtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJtiBees(on root: SCNNode) {
        if root.childNode(withName: "htJtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtiDew(on root: SCNNode) {
        if root.childNode(withName: "htJtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtiStone(on root: SCNNode) {
        if root.childNode(withName: "htJtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtiBase(on root: SCNNode) {
        if root.childNode(withName: "htJtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
