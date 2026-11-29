import SceneKit
import UIKit

/// Soft HT SoftStrapEndBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapEndBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOFBlooms(on: root)
        addKOFStems(on: root)
        addKOFLeaves(on: root)
        addKOFBees(on: root)
        addKOFDew(on: root)
        addKOFGrass(on: root)
        addKOFButterfly(on: root)
        addKOFStone(on: root)
        addKOFSoil(on: root)
        addKOFCloth(on: root)
        addKOFBase(on: root)
        addKOFShadow(on: root)
        polishSoftStrapEndBarnMossCrestMaterials(on: root)
    }

    private static func addKOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapEndBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOFStems(on root: SCNNode) {
        if root.childNode(withName: "htKOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapEndBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapEndBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOFBees(on root: SCNNode) {
        if root.childNode(withName: "htKOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapEndBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOFDew(on root: SCNNode) {
        if root.childNode(withName: "htKOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapEndBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapEndBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapEndBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOFStone(on root: SCNNode) {
        if root.childNode(withName: "htKOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapEndBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapEndBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapEndBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOFBase(on root: SCNNode) {
        if root.childNode(withName: "htKOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapEndBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapEndBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapEndBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
