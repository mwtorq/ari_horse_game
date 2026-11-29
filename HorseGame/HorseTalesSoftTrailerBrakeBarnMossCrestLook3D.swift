import SceneKit
import UIKit

/// Soft HT SoftTrailerBrakeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerBrakeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUVBlooms(on: root)
        addFUVStems(on: root)
        addFUVLeaves(on: root)
        addFUVBees(on: root)
        addFUVDew(on: root)
        addFUVGrass(on: root)
        addFUVButterfly(on: root)
        addFUVStone(on: root)
        addFUVSoil(on: root)
        addFUVCloth(on: root)
        addFUVBase(on: root)
        addFUVShadow(on: root)
        polishSoftTrailerBrakeBarnMossCrestMaterials(on: root)
    }

    private static func addFUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerBrakeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUVStems(on root: SCNNode) {
        if root.childNode(withName: "htFUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerBrakeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerBrakeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUVBees(on root: SCNNode) {
        if root.childNode(withName: "htFUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerBrakeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUVDew(on root: SCNNode) {
        if root.childNode(withName: "htFUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerBrakeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerBrakeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerBrakeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUVStone(on root: SCNNode) {
        if root.childNode(withName: "htFUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerBrakeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerBrakeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerBrakeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUVBase(on root: SCNNode) {
        if root.childNode(withName: "htFUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerBrakeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerBrakeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerBrakeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
