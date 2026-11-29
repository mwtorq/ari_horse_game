import SceneKit
import UIKit

/// Soft HT SoftTrailerRampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerRampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUEBlooms(on: root)
        addFUEStems(on: root)
        addFUELeaves(on: root)
        addFUEBees(on: root)
        addFUEDew(on: root)
        addFUEGrass(on: root)
        addFUEButterfly(on: root)
        addFUEStone(on: root)
        addFUESoil(on: root)
        addFUECloth(on: root)
        addFUEBase(on: root)
        addFUEShadow(on: root)
        polishSoftTrailerRampBarnMossCrestMaterials(on: root)
    }

    private static func addFUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerRampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUEStems(on root: SCNNode) {
        if root.childNode(withName: "htFUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerRampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerRampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUEBees(on root: SCNNode) {
        if root.childNode(withName: "htFUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerRampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUEDew(on root: SCNNode) {
        if root.childNode(withName: "htFUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerRampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerRampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerRampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUEStone(on root: SCNNode) {
        if root.childNode(withName: "htFUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerRampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUESoil(on root: SCNNode) {
        if root.childNode(withName: "htFUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerRampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUECloth(on root: SCNNode) {
        if root.childNode(withName: "htFUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerRampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUEBase(on root: SCNNode) {
        if root.childNode(withName: "htFUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerRampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerRampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerRampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
