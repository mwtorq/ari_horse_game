import SceneKit
import UIKit

/// Soft HT SoftQuicSilverWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuicSilverWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSSBlooms(on: root)
        addFSSStems(on: root)
        addFSSLeaves(on: root)
        addFSSBees(on: root)
        addFSSDew(on: root)
        addFSSGrass(on: root)
        addFSSButterfly(on: root)
        addFSSStone(on: root)
        addFSSSoil(on: root)
        addFSSCloth(on: root)
        addFSSBase(on: root)
        addFSSShadow(on: root)
        polishSoftQuicSilverWashMossCrestMaterials(on: root)
    }

    private static func addFSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuicSilverWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSSStems(on root: SCNNode) {
        if root.childNode(withName: "htFSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuicSilverWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuicSilverWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSSBees(on root: SCNNode) {
        if root.childNode(withName: "htFSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuicSilverWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSSDew(on root: SCNNode) {
        if root.childNode(withName: "htFSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuicSilverWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuicSilverWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuicSilverWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSSStone(on root: SCNNode) {
        if root.childNode(withName: "htFSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuicSilverWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuicSilverWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuicSilverWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSSBase(on root: SCNNode) {
        if root.childNode(withName: "htFSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuicSilverWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuicSilverWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuicSilverWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
