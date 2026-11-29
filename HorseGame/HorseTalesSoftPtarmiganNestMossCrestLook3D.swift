import SceneKit
import UIKit

/// Soft HT SoftPtarmiganNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPtarmiganNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNFBlooms(on: root)
        addBNFStems(on: root)
        addBNFLeaves(on: root)
        addBNFBees(on: root)
        addBNFDew(on: root)
        addBNFGrass(on: root)
        addBNFButterfly(on: root)
        addBNFStone(on: root)
        addBNFSoil(on: root)
        addBNFCloth(on: root)
        addBNFBase(on: root)
        addBNFShadow(on: root)
        polishSoftPtarmiganNestMossCrestMaterials(on: root)
    }

    private static func addBNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPtarmiganNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNFStems(on root: SCNNode) {
        if root.childNode(withName: "htBNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPtarmiganNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPtarmiganNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNFBees(on root: SCNNode) {
        if root.childNode(withName: "htBNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPtarmiganNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNFDew(on root: SCNNode) {
        if root.childNode(withName: "htBNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPtarmiganNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPtarmiganNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPtarmiganNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNFStone(on root: SCNNode) {
        if root.childNode(withName: "htBNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPtarmiganNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPtarmiganNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPtarmiganNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNFBase(on root: SCNNode) {
        if root.childNode(withName: "htBNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPtarmiganNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPtarmiganNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPtarmiganNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
