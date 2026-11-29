import SceneKit
import UIKit

/// Soft HT SoftFramingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFramingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAEBlooms(on: root)
        addDAEStems(on: root)
        addDAELeaves(on: root)
        addDAEBees(on: root)
        addDAEDew(on: root)
        addDAEGrass(on: root)
        addDAEButterfly(on: root)
        addDAEStone(on: root)
        addDAESoil(on: root)
        addDAECloth(on: root)
        addDAEBase(on: root)
        addDAEShadow(on: root)
        polishSoftFramingHammerMossCrestMaterials(on: root)
    }

    private static func addDAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFramingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAEStems(on root: SCNNode) {
        if root.childNode(withName: "htDAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFramingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFramingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAEBees(on root: SCNNode) {
        if root.childNode(withName: "htDAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFramingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAEDew(on root: SCNNode) {
        if root.childNode(withName: "htDAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFramingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFramingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFramingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAEStone(on root: SCNNode) {
        if root.childNode(withName: "htDAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFramingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAESoil(on root: SCNNode) {
        if root.childNode(withName: "htDAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFramingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAECloth(on root: SCNNode) {
        if root.childNode(withName: "htDAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFramingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAEBase(on root: SCNNode) {
        if root.childNode(withName: "htDAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFramingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFramingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFramingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
