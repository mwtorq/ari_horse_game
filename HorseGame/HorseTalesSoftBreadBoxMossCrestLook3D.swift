import SceneKit
import UIKit

/// Soft HT SoftBreadBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreadBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUFBlooms(on: root)
        addDUFStems(on: root)
        addDUFLeaves(on: root)
        addDUFBees(on: root)
        addDUFDew(on: root)
        addDUFGrass(on: root)
        addDUFButterfly(on: root)
        addDUFStone(on: root)
        addDUFSoil(on: root)
        addDUFCloth(on: root)
        addDUFBase(on: root)
        addDUFShadow(on: root)
        polishSoftBreadBoxMossCrestMaterials(on: root)
    }

    private static func addDUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreadBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUFStems(on root: SCNNode) {
        if root.childNode(withName: "htDUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreadBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreadBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUFBees(on root: SCNNode) {
        if root.childNode(withName: "htDUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreadBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUFDew(on root: SCNNode) {
        if root.childNode(withName: "htDUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreadBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreadBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreadBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUFStone(on root: SCNNode) {
        if root.childNode(withName: "htDUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreadBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreadBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreadBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUFBase(on root: SCNNode) {
        if root.childNode(withName: "htDUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreadBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreadBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreadBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
