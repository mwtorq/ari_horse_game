import SceneKit
import UIKit

/// Soft HT SoftCoreEndBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreEndBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYFBlooms(on: root)
        addJYFStems(on: root)
        addJYFLeaves(on: root)
        addJYFBees(on: root)
        addJYFDew(on: root)
        addJYFGrass(on: root)
        addJYFButterfly(on: root)
        addJYFStone(on: root)
        addJYFSoil(on: root)
        addJYFCloth(on: root)
        addJYFBase(on: root)
        addJYFShadow(on: root)
        polishSoftCoreEndBarnMossCrestMaterials(on: root)
    }

    private static func addJYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreEndBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYFStems(on root: SCNNode) {
        if root.childNode(withName: "htJYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreEndBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreEndBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYFBees(on root: SCNNode) {
        if root.childNode(withName: "htJYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreEndBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYFDew(on root: SCNNode) {
        if root.childNode(withName: "htJYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreEndBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreEndBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreEndBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYFStone(on root: SCNNode) {
        if root.childNode(withName: "htJYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreEndBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreEndBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreEndBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYFBase(on root: SCNNode) {
        if root.childNode(withName: "htJYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreEndBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreEndBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreEndBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
