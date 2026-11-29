import SceneKit
import UIKit

/// Soft HT SoftStallFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVFBlooms(on: root)
        addAVFStems(on: root)
        addAVFLeaves(on: root)
        addAVFBees(on: root)
        addAVFDew(on: root)
        addAVFGrass(on: root)
        addAVFButterfly(on: root)
        addAVFStone(on: root)
        addAVFSoil(on: root)
        addAVFCloth(on: root)
        addAVFBase(on: root)
        addAVFShadow(on: root)
        polishSoftStallFanMossCrestMaterials(on: root)
    }

    private static func addAVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVFStems(on root: SCNNode) {
        if root.childNode(withName: "htAVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVFBees(on root: SCNNode) {
        if root.childNode(withName: "htAVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVFDew(on root: SCNNode) {
        if root.childNode(withName: "htAVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVFStone(on root: SCNNode) {
        if root.childNode(withName: "htAVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVFBase(on root: SCNNode) {
        if root.childNode(withName: "htAVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
