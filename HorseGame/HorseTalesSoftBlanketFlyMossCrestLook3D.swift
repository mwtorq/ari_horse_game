import SceneKit
import UIKit

/// Soft HT SoftBlanketFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQRBlooms(on: root)
        addHQRStems(on: root)
        addHQRLeaves(on: root)
        addHQRBees(on: root)
        addHQRDew(on: root)
        addHQRGrass(on: root)
        addHQRButterfly(on: root)
        addHQRStone(on: root)
        addHQRSoil(on: root)
        addHQRCloth(on: root)
        addHQRBase(on: root)
        addHQRShadow(on: root)
        polishSoftBlanketFlyMossCrestMaterials(on: root)
    }

    private static func addHQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQRStems(on root: SCNNode) {
        if root.childNode(withName: "htHQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQRBees(on root: SCNNode) {
        if root.childNode(withName: "htHQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQRDew(on root: SCNNode) {
        if root.childNode(withName: "htHQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQRStone(on root: SCNNode) {
        if root.childNode(withName: "htHQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQRBase(on root: SCNNode) {
        if root.childNode(withName: "htHQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
