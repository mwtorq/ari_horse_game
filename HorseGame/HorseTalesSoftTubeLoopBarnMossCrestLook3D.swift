import SceneKit
import UIKit

/// Soft HT SoftTubeLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSFBlooms(on: root)
        addJSFStems(on: root)
        addJSFLeaves(on: root)
        addJSFBees(on: root)
        addJSFDew(on: root)
        addJSFGrass(on: root)
        addJSFButterfly(on: root)
        addJSFStone(on: root)
        addJSFSoil(on: root)
        addJSFCloth(on: root)
        addJSFBase(on: root)
        addJSFShadow(on: root)
        polishSoftTubeLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSFStems(on root: SCNNode) {
        if root.childNode(withName: "htJSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSFBees(on root: SCNNode) {
        if root.childNode(withName: "htJSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSFDew(on root: SCNNode) {
        if root.childNode(withName: "htJSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSFStone(on root: SCNNode) {
        if root.childNode(withName: "htJSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSFBase(on root: SCNNode) {
        if root.childNode(withName: "htJSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
