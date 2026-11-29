import SceneKit
import UIKit

/// Soft HT SoftGhostPepperBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGhostPepperBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFssBlooms(on: root)
        addFssStems(on: root)
        addFssLeaves(on: root)
        addFssBees(on: root)
        addFssDew(on: root)
        addFssGrass(on: root)
        addFssButterfly(on: root)
        addFssStone(on: root)
        addFssSoil(on: root)
        addFssCloth(on: root)
        addFssBase(on: root)
        addFssShadow(on: root)
        polishSoftGhostPepperBloomCrestMaterials(on: root)
    }

    private static func addFssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGhostPepperBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFssStems(on root: SCNNode) {
        if root.childNode(withName: "htFssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGhostPepperBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGhostPepperBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFssBees(on root: SCNNode) {
        if root.childNode(withName: "htFssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGhostPepperBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFssDew(on root: SCNNode) {
        if root.childNode(withName: "htFssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGhostPepperBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFssGrass(on root: SCNNode) {
        if root.childNode(withName: "htFssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGhostPepperBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGhostPepperBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFssStone(on root: SCNNode) {
        if root.childNode(withName: "htFssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGhostPepperBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFssSoil(on root: SCNNode) {
        if root.childNode(withName: "htFssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGhostPepperBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFssCloth(on root: SCNNode) {
        if root.childNode(withName: "htFssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGhostPepperBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFssBase(on root: SCNNode) {
        if root.childNode(withName: "htFssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGhostPepperBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFssShadow(on root: SCNNode) {
        if root.childNode(withName: "htFssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFssShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGhostPepperBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGhostPepperBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
