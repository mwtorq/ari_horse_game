import SceneKit
import UIKit

/// Soft HT SoftDoveCoteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoveCoteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOLBlooms(on: root)
        addBOLStems(on: root)
        addBOLLeaves(on: root)
        addBOLBees(on: root)
        addBOLDew(on: root)
        addBOLGrass(on: root)
        addBOLButterfly(on: root)
        addBOLStone(on: root)
        addBOLSoil(on: root)
        addBOLCloth(on: root)
        addBOLBase(on: root)
        addBOLShadow(on: root)
        polishSoftDoveCoteMossCrestMaterials(on: root)
    }

    private static func addBOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoveCoteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOLStems(on root: SCNNode) {
        if root.childNode(withName: "htBOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoveCoteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoveCoteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOLBees(on root: SCNNode) {
        if root.childNode(withName: "htBOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoveCoteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOLDew(on root: SCNNode) {
        if root.childNode(withName: "htBOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoveCoteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoveCoteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoveCoteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOLStone(on root: SCNNode) {
        if root.childNode(withName: "htBOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoveCoteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoveCoteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoveCoteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOLBase(on root: SCNNode) {
        if root.childNode(withName: "htBOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoveCoteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoveCoteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoveCoteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
