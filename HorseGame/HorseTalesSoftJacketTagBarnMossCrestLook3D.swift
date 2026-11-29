import SceneKit
import UIKit

/// Soft HT SoftJacketTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJFBlooms(on: root)
        addIJFStems(on: root)
        addIJFLeaves(on: root)
        addIJFBees(on: root)
        addIJFDew(on: root)
        addIJFGrass(on: root)
        addIJFButterfly(on: root)
        addIJFStone(on: root)
        addIJFSoil(on: root)
        addIJFCloth(on: root)
        addIJFBase(on: root)
        addIJFShadow(on: root)
        polishSoftJacketTagBarnMossCrestMaterials(on: root)
    }

    private static func addIJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJFStems(on root: SCNNode) {
        if root.childNode(withName: "htIJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJFBees(on root: SCNNode) {
        if root.childNode(withName: "htIJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJFDew(on root: SCNNode) {
        if root.childNode(withName: "htIJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJFStone(on root: SCNNode) {
        if root.childNode(withName: "htIJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJFBase(on root: SCNNode) {
        if root.childNode(withName: "htIJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
