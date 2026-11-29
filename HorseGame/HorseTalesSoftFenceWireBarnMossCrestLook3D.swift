import SceneKit
import UIKit

/// Soft HT SoftFenceWireBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceWireBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXFBlooms(on: root)
        addFXFStems(on: root)
        addFXFLeaves(on: root)
        addFXFBees(on: root)
        addFXFDew(on: root)
        addFXFGrass(on: root)
        addFXFButterfly(on: root)
        addFXFStone(on: root)
        addFXFSoil(on: root)
        addFXFCloth(on: root)
        addFXFBase(on: root)
        addFXFShadow(on: root)
        polishSoftFenceWireBarnMossCrestMaterials(on: root)
    }

    private static func addFXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceWireBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXFStems(on root: SCNNode) {
        if root.childNode(withName: "htFXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceWireBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceWireBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXFBees(on root: SCNNode) {
        if root.childNode(withName: "htFXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceWireBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXFDew(on root: SCNNode) {
        if root.childNode(withName: "htFXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceWireBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceWireBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceWireBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXFStone(on root: SCNNode) {
        if root.childNode(withName: "htFXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceWireBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWireBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWireBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXFBase(on root: SCNNode) {
        if root.childNode(withName: "htFXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWireBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWireBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceWireBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
