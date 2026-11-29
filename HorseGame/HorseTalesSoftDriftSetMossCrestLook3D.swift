import SceneKit
import UIKit

/// Soft HT SoftDriftSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDriftSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBFBlooms(on: root)
        addDBFStems(on: root)
        addDBFLeaves(on: root)
        addDBFBees(on: root)
        addDBFDew(on: root)
        addDBFGrass(on: root)
        addDBFButterfly(on: root)
        addDBFStone(on: root)
        addDBFSoil(on: root)
        addDBFCloth(on: root)
        addDBFBase(on: root)
        addDBFShadow(on: root)
        polishSoftDriftSetMossCrestMaterials(on: root)
    }

    private static func addDBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDriftSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBFStems(on root: SCNNode) {
        if root.childNode(withName: "htDBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDriftSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDriftSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBFBees(on root: SCNNode) {
        if root.childNode(withName: "htDBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDriftSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBFDew(on root: SCNNode) {
        if root.childNode(withName: "htDBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDriftSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDriftSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDriftSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBFStone(on root: SCNNode) {
        if root.childNode(withName: "htDBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDriftSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDriftSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDriftSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBFBase(on root: SCNNode) {
        if root.childNode(withName: "htDBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDriftSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDriftSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDriftSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
