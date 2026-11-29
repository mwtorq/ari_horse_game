import SceneKit
import UIKit

/// Soft HT SoftBadgeMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNFBlooms(on: root)
        addJNFStems(on: root)
        addJNFLeaves(on: root)
        addJNFBees(on: root)
        addJNFDew(on: root)
        addJNFGrass(on: root)
        addJNFButterfly(on: root)
        addJNFStone(on: root)
        addJNFSoil(on: root)
        addJNFCloth(on: root)
        addJNFBase(on: root)
        addJNFShadow(on: root)
        polishSoftBadgeMountBarnMossCrestMaterials(on: root)
    }

    private static func addJNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNFStems(on root: SCNNode) {
        if root.childNode(withName: "htJNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNFBees(on root: SCNNode) {
        if root.childNode(withName: "htJNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNFDew(on root: SCNNode) {
        if root.childNode(withName: "htJNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNFStone(on root: SCNNode) {
        if root.childNode(withName: "htJNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNFBase(on root: SCNNode) {
        if root.childNode(withName: "htJNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
