import SceneKit
import UIKit

/// Soft HT SoftSpurStrapRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurStrapRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNFBlooms(on: root)
        addGNFStems(on: root)
        addGNFLeaves(on: root)
        addGNFBees(on: root)
        addGNFDew(on: root)
        addGNFGrass(on: root)
        addGNFButterfly(on: root)
        addGNFStone(on: root)
        addGNFSoil(on: root)
        addGNFCloth(on: root)
        addGNFBase(on: root)
        addGNFShadow(on: root)
        polishSoftSpurStrapRaceMossCrestMaterials(on: root)
    }

    private static func addGNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurStrapRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNFStems(on root: SCNNode) {
        if root.childNode(withName: "htGNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurStrapRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurStrapRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNFBees(on root: SCNNode) {
        if root.childNode(withName: "htGNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurStrapRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNFDew(on root: SCNNode) {
        if root.childNode(withName: "htGNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurStrapRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurStrapRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurStrapRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNFStone(on root: SCNNode) {
        if root.childNode(withName: "htGNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurStrapRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurStrapRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurStrapRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNFBase(on root: SCNNode) {
        if root.childNode(withName: "htGNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurStrapRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurStrapRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurStrapRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
