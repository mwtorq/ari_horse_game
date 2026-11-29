import SceneKit
import UIKit

/// Soft HT SoftGlazingPuttyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlazingPuttyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPFBlooms(on: root)
        addEPFStems(on: root)
        addEPFLeaves(on: root)
        addEPFBees(on: root)
        addEPFDew(on: root)
        addEPFGrass(on: root)
        addEPFButterfly(on: root)
        addEPFStone(on: root)
        addEPFSoil(on: root)
        addEPFCloth(on: root)
        addEPFBase(on: root)
        addEPFShadow(on: root)
        polishSoftGlazingPuttyMossCrestMaterials(on: root)
    }

    private static func addEPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlazingPuttyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPFStems(on root: SCNNode) {
        if root.childNode(withName: "htEPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlazingPuttyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlazingPuttyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPFBees(on root: SCNNode) {
        if root.childNode(withName: "htEPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlazingPuttyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPFDew(on root: SCNNode) {
        if root.childNode(withName: "htEPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlazingPuttyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlazingPuttyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlazingPuttyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPFStone(on root: SCNNode) {
        if root.childNode(withName: "htEPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlazingPuttyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlazingPuttyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlazingPuttyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPFBase(on root: SCNNode) {
        if root.childNode(withName: "htEPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlazingPuttyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlazingPuttyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlazingPuttyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
