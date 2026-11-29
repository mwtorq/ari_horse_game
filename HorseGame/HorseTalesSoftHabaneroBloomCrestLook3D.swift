import SceneKit
import UIKit

/// Soft HT SoftHabaneroBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHabaneroBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVssBlooms(on: root)
        addVssStems(on: root)
        addVssLeaves(on: root)
        addVssBees(on: root)
        addVssDew(on: root)
        addVssGrass(on: root)
        addVssButterfly(on: root)
        addVssStone(on: root)
        addVssSoil(on: root)
        addVssCloth(on: root)
        addVssBase(on: root)
        addVssShadow(on: root)
        polishSoftHabaneroBloomCrestMaterials(on: root)
    }

    private static func addVssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHabaneroBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVssStems(on root: SCNNode) {
        if root.childNode(withName: "htVssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHabaneroBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHabaneroBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVssBees(on root: SCNNode) {
        if root.childNode(withName: "htVssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHabaneroBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVssDew(on root: SCNNode) {
        if root.childNode(withName: "htVssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHabaneroBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVssGrass(on root: SCNNode) {
        if root.childNode(withName: "htVssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHabaneroBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHabaneroBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVssStone(on root: SCNNode) {
        if root.childNode(withName: "htVssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHabaneroBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVssSoil(on root: SCNNode) {
        if root.childNode(withName: "htVssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHabaneroBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVssCloth(on root: SCNNode) {
        if root.childNode(withName: "htVssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHabaneroBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVssBase(on root: SCNNode) {
        if root.childNode(withName: "htVssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHabaneroBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVssShadow(on root: SCNNode) {
        if root.childNode(withName: "htVssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVssShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHabaneroBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHabaneroBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
