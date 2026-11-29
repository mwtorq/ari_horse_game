import SceneKit
import UIKit

/// Soft HT SoftGroomingKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomingKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLycBlooms(on: root)
        addLycStems(on: root)
        addLycLeaves(on: root)
        addLycBees(on: root)
        addLycDew(on: root)
        addLycGrass(on: root)
        addLycButterfly(on: root)
        addLycStone(on: root)
        addLycSoil(on: root)
        addLycCloth(on: root)
        addLycBase(on: root)
        addLycShadow(on: root)
        polishSoftGroomingKitMossCrestMaterials(on: root)
    }

    private static func addLycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomingKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLycStems(on root: SCNNode) {
        if root.childNode(withName: "htLycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomingKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomingKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLycBees(on root: SCNNode) {
        if root.childNode(withName: "htLycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomingKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLycDew(on root: SCNNode) {
        if root.childNode(withName: "htLycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomingKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLycGrass(on root: SCNNode) {
        if root.childNode(withName: "htLycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomingKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomingKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLycStone(on root: SCNNode) {
        if root.childNode(withName: "htLycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomingKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLycSoil(on root: SCNNode) {
        if root.childNode(withName: "htLycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomingKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLycCloth(on root: SCNNode) {
        if root.childNode(withName: "htLycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomingKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLycBase(on root: SCNNode) {
        if root.childNode(withName: "htLycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomingKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLycShadow(on root: SCNNode) {
        if root.childNode(withName: "htLycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLycShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomingKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomingKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
