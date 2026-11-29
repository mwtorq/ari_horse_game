import SceneKit
import UIKit

/// Soft HT SoftTouchUpGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTouchUpGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOFBlooms(on: root)
        addEOFStems(on: root)
        addEOFLeaves(on: root)
        addEOFBees(on: root)
        addEOFDew(on: root)
        addEOFGrass(on: root)
        addEOFButterfly(on: root)
        addEOFStone(on: root)
        addEOFSoil(on: root)
        addEOFCloth(on: root)
        addEOFBase(on: root)
        addEOFShadow(on: root)
        polishSoftTouchUpGunMossCrestMaterials(on: root)
    }

    private static func addEOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTouchUpGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOFStems(on root: SCNNode) {
        if root.childNode(withName: "htEOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTouchUpGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTouchUpGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOFBees(on root: SCNNode) {
        if root.childNode(withName: "htEOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTouchUpGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOFDew(on root: SCNNode) {
        if root.childNode(withName: "htEOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTouchUpGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTouchUpGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTouchUpGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOFStone(on root: SCNNode) {
        if root.childNode(withName: "htEOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTouchUpGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTouchUpGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTouchUpGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOFBase(on root: SCNNode) {
        if root.childNode(withName: "htEOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTouchUpGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTouchUpGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTouchUpGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
