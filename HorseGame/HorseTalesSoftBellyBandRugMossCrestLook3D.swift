import SceneKit
import UIKit

/// Soft HT SoftBellyBandRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellyBandRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHFBlooms(on: root)
        addFHFStems(on: root)
        addFHFLeaves(on: root)
        addFHFBees(on: root)
        addFHFDew(on: root)
        addFHFGrass(on: root)
        addFHFButterfly(on: root)
        addFHFStone(on: root)
        addFHFSoil(on: root)
        addFHFCloth(on: root)
        addFHFBase(on: root)
        addFHFShadow(on: root)
        polishSoftBellyBandRugMossCrestMaterials(on: root)
    }

    private static func addFHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellyBandRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHFStems(on root: SCNNode) {
        if root.childNode(withName: "htFHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellyBandRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellyBandRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHFBees(on root: SCNNode) {
        if root.childNode(withName: "htFHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellyBandRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHFDew(on root: SCNNode) {
        if root.childNode(withName: "htFHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellyBandRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellyBandRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellyBandRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHFStone(on root: SCNNode) {
        if root.childNode(withName: "htFHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellyBandRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellyBandRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellyBandRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHFBase(on root: SCNNode) {
        if root.childNode(withName: "htFHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellyBandRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBellyBandRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellyBandRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
