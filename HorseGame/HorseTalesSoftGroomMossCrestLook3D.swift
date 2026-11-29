import SceneKit
import UIKit

/// Soft HT SoftGroomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOtiBlooms(on: root)
        addOtiStems(on: root)
        addOtiLeaves(on: root)
        addOtiBees(on: root)
        addOtiDew(on: root)
        addOtiGrass(on: root)
        addOtiButterfly(on: root)
        addOtiStone(on: root)
        addOtiSoil(on: root)
        addOtiCloth(on: root)
        addOtiBase(on: root)
        addOtiShadow(on: root)
        polishSoftGroomMossCrestMaterials(on: root)
    }

    private static func addOtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtiStems(on root: SCNNode) {
        if root.childNode(withName: "htOtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOtiBees(on root: SCNNode) {
        if root.childNode(withName: "htOtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtiDew(on root: SCNNode) {
        if root.childNode(withName: "htOtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtiStone(on root: SCNNode) {
        if root.childNode(withName: "htOtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtiBase(on root: SCNNode) {
        if root.childNode(withName: "htOtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
