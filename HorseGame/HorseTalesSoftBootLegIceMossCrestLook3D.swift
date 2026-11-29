import SceneKit
import UIKit

/// Soft HT SoftBootLegIceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegIceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTFBlooms(on: root)
        addHTFStems(on: root)
        addHTFLeaves(on: root)
        addHTFBees(on: root)
        addHTFDew(on: root)
        addHTFGrass(on: root)
        addHTFButterfly(on: root)
        addHTFStone(on: root)
        addHTFSoil(on: root)
        addHTFCloth(on: root)
        addHTFBase(on: root)
        addHTFShadow(on: root)
        polishSoftBootLegIceMossCrestMaterials(on: root)
    }

    private static func addHTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegIceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTFStems(on root: SCNNode) {
        if root.childNode(withName: "htHTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegIceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegIceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTFBees(on root: SCNNode) {
        if root.childNode(withName: "htHTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegIceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTFDew(on root: SCNNode) {
        if root.childNode(withName: "htHTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegIceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegIceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegIceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTFStone(on root: SCNNode) {
        if root.childNode(withName: "htHTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegIceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegIceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegIceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTFBase(on root: SCNNode) {
        if root.childNode(withName: "htHTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegIceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegIceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegIceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
