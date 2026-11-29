import SceneKit
import UIKit

/// Soft HT SoftGroundPineCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundPineCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIanBlooms(on: root)
        addIanStems(on: root)
        addIanLeaves(on: root)
        addIanBees(on: root)
        addIanDew(on: root)
        addIanGrass(on: root)
        addIanButterfly(on: root)
        addIanStone(on: root)
        addIanSoil(on: root)
        addIanCloth(on: root)
        addIanBase(on: root)
        addIanShadow(on: root)
        polishSoftGroundPineCrestMaterials(on: root)
    }

    private static func addIanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundPineCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIanStems(on root: SCNNode) {
        if root.childNode(withName: "htIanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundPineCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundPineCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIanBees(on root: SCNNode) {
        if root.childNode(withName: "htIanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundPineCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIanDew(on root: SCNNode) {
        if root.childNode(withName: "htIanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundPineCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIanGrass(on root: SCNNode) {
        if root.childNode(withName: "htIanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundPineCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundPineCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIanStone(on root: SCNNode) {
        if root.childNode(withName: "htIanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundPineCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIanSoil(on root: SCNNode) {
        if root.childNode(withName: "htIanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPineCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIanCloth(on root: SCNNode) {
        if root.childNode(withName: "htIanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPineCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIanBase(on root: SCNNode) {
        if root.childNode(withName: "htIanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPineCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIanShadow(on root: SCNNode) {
        if root.childNode(withName: "htIanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIanShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundPineCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundPineCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
