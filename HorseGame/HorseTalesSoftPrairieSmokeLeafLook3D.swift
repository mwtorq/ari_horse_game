import SceneKit
import UIKit

/// Soft HT SoftPrairieSmokeLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieSmokeLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPsfBlooms(on: root)
        addPsfStems(on: root)
        addPsfLeaves(on: root)
        addPsfBees(on: root)
        addPsfDew(on: root)
        addPsfGrass(on: root)
        addPsfButterfly(on: root)
        addPsfStone(on: root)
        addPsfSoil(on: root)
        addPsfCloth(on: root)
        addPsfBase(on: root)
        addPsfShadow(on: root)
        polishSoftPrairieSmokeLeafMaterials(on: root)
    }

    private static func addPsfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieSmokeLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsfStems(on root: SCNNode) {
        if root.childNode(withName: "htPsfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieSmokeLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieSmokeLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsfBees(on root: SCNNode) {
        if root.childNode(withName: "htPsfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieSmokeLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsfDew(on root: SCNNode) {
        if root.childNode(withName: "htPsfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieSmokeLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsfGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieSmokeLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieSmokeLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsfStone(on root: SCNNode) {
        if root.childNode(withName: "htPsfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieSmokeLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsfCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsfBase(on root: SCNNode) {
        if root.childNode(withName: "htPsfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieSmokeLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
