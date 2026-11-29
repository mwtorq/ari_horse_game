import SceneKit
import UIKit

/// Soft HT SoftHayloftBeamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftBeamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTFBlooms(on: root)
        addGTFStems(on: root)
        addGTFLeaves(on: root)
        addGTFBees(on: root)
        addGTFDew(on: root)
        addGTFGrass(on: root)
        addGTFButterfly(on: root)
        addGTFStone(on: root)
        addGTFSoil(on: root)
        addGTFCloth(on: root)
        addGTFBase(on: root)
        addGTFShadow(on: root)
        polishSoftHayloftBeamMossCrestMaterials(on: root)
    }

    private static func addGTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftBeamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTFStems(on root: SCNNode) {
        if root.childNode(withName: "htGTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftBeamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftBeamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTFBees(on root: SCNNode) {
        if root.childNode(withName: "htGTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftBeamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTFDew(on root: SCNNode) {
        if root.childNode(withName: "htGTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftBeamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftBeamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftBeamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTFStone(on root: SCNNode) {
        if root.childNode(withName: "htGTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftBeamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftBeamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftBeamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTFBase(on root: SCNNode) {
        if root.childNode(withName: "htGTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftBeamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftBeamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftBeamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
