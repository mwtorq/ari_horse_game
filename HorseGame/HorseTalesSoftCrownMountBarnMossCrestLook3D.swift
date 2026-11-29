import SceneKit
import UIKit

/// Soft HT SoftCrownMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHABlooms(on: root)
        addJHAStems(on: root)
        addJHALeaves(on: root)
        addJHABees(on: root)
        addJHADew(on: root)
        addJHAGrass(on: root)
        addJHAButterfly(on: root)
        addJHAStone(on: root)
        addJHASoil(on: root)
        addJHACloth(on: root)
        addJHABase(on: root)
        addJHAShadow(on: root)
        polishSoftCrownMountBarnMossCrestMaterials(on: root)
    }

    private static func addJHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHAStems(on root: SCNNode) {
        if root.childNode(withName: "htJHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHABees(on root: SCNNode) {
        if root.childNode(withName: "htJHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHADew(on root: SCNNode) {
        if root.childNode(withName: "htJHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHAStone(on root: SCNNode) {
        if root.childNode(withName: "htJHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHASoil(on root: SCNNode) {
        if root.childNode(withName: "htJHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHACloth(on root: SCNNode) {
        if root.childNode(withName: "htJHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHABase(on root: SCNNode) {
        if root.childNode(withName: "htJHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
