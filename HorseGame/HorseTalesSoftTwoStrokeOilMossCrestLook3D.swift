import SceneKit
import UIKit

/// Soft HT SoftTwoStrokeOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwoStrokeOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTFBlooms(on: root)
        addCTFStems(on: root)
        addCTFLeaves(on: root)
        addCTFBees(on: root)
        addCTFDew(on: root)
        addCTFGrass(on: root)
        addCTFButterfly(on: root)
        addCTFStone(on: root)
        addCTFSoil(on: root)
        addCTFCloth(on: root)
        addCTFBase(on: root)
        addCTFShadow(on: root)
        polishSoftTwoStrokeOilMossCrestMaterials(on: root)
    }

    private static func addCTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwoStrokeOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTFStems(on root: SCNNode) {
        if root.childNode(withName: "htCTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwoStrokeOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwoStrokeOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTFBees(on root: SCNNode) {
        if root.childNode(withName: "htCTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwoStrokeOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTFDew(on root: SCNNode) {
        if root.childNode(withName: "htCTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwoStrokeOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwoStrokeOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwoStrokeOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTFStone(on root: SCNNode) {
        if root.childNode(withName: "htCTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwoStrokeOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwoStrokeOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwoStrokeOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTFBase(on root: SCNNode) {
        if root.childNode(withName: "htCTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwoStrokeOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwoStrokeOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwoStrokeOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
