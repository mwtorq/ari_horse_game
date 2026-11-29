import SceneKit
import UIKit

/// Soft HT SoftSeamSealerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeamSealerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESFBlooms(on: root)
        addESFStems(on: root)
        addESFLeaves(on: root)
        addESFBees(on: root)
        addESFDew(on: root)
        addESFGrass(on: root)
        addESFButterfly(on: root)
        addESFStone(on: root)
        addESFSoil(on: root)
        addESFCloth(on: root)
        addESFBase(on: root)
        addESFShadow(on: root)
        polishSoftSeamSealerMossCrestMaterials(on: root)
    }

    private static func addESFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeamSealerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESFStems(on root: SCNNode) {
        if root.childNode(withName: "htESFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeamSealerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeamSealerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESFBees(on root: SCNNode) {
        if root.childNode(withName: "htESFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeamSealerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESFDew(on root: SCNNode) {
        if root.childNode(withName: "htESFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeamSealerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESFGrass(on root: SCNNode) {
        if root.childNode(withName: "htESFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeamSealerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeamSealerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESFStone(on root: SCNNode) {
        if root.childNode(withName: "htESFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeamSealerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESFSoil(on root: SCNNode) {
        if root.childNode(withName: "htESFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeamSealerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESFCloth(on root: SCNNode) {
        if root.childNode(withName: "htESFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeamSealerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESFBase(on root: SCNNode) {
        if root.childNode(withName: "htESFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeamSealerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESFShadow(on root: SCNNode) {
        if root.childNode(withName: "htESFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeamSealerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeamSealerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
