import SceneKit
import UIKit

/// Soft HT SoftClubHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClubHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDASBlooms(on: root)
        addDASStems(on: root)
        addDASLeaves(on: root)
        addDASBees(on: root)
        addDASDew(on: root)
        addDASGrass(on: root)
        addDASButterfly(on: root)
        addDASStone(on: root)
        addDASSoil(on: root)
        addDASCloth(on: root)
        addDASBase(on: root)
        addDASShadow(on: root)
        polishSoftClubHammerMossCrestMaterials(on: root)
    }

    private static func addDASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClubHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDASStems(on root: SCNNode) {
        if root.childNode(withName: "htDASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClubHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClubHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDASBees(on root: SCNNode) {
        if root.childNode(withName: "htDASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClubHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDASDew(on root: SCNNode) {
        if root.childNode(withName: "htDASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClubHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDASGrass(on root: SCNNode) {
        if root.childNode(withName: "htDASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClubHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClubHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDASStone(on root: SCNNode) {
        if root.childNode(withName: "htDASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClubHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDASSoil(on root: SCNNode) {
        if root.childNode(withName: "htDASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClubHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDASCloth(on root: SCNNode) {
        if root.childNode(withName: "htDASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClubHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDASBase(on root: SCNNode) {
        if root.childNode(withName: "htDASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClubHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDASShadow(on root: SCNNode) {
        if root.childNode(withName: "htDASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDASShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClubHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClubHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
