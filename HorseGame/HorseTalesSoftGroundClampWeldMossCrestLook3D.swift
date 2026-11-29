import SceneKit
import UIKit

/// Soft HT SoftGroundClampWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundClampWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHLBlooms(on: root)
        addEHLStems(on: root)
        addEHLLeaves(on: root)
        addEHLBees(on: root)
        addEHLDew(on: root)
        addEHLGrass(on: root)
        addEHLButterfly(on: root)
        addEHLStone(on: root)
        addEHLSoil(on: root)
        addEHLCloth(on: root)
        addEHLBase(on: root)
        addEHLShadow(on: root)
        polishSoftGroundClampWeldMossCrestMaterials(on: root)
    }

    private static func addEHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundClampWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHLStems(on root: SCNNode) {
        if root.childNode(withName: "htEHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundClampWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundClampWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHLBees(on root: SCNNode) {
        if root.childNode(withName: "htEHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundClampWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHLDew(on root: SCNNode) {
        if root.childNode(withName: "htEHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundClampWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundClampWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundClampWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHLStone(on root: SCNNode) {
        if root.childNode(withName: "htEHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundClampWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroundClampWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroundClampWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHLBase(on root: SCNNode) {
        if root.childNode(withName: "htEHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroundClampWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroundClampWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundClampWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
