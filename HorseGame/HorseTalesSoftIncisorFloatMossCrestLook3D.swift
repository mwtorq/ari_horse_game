import SceneKit
import UIKit

/// Soft HT SoftIncisorFloatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIncisorFloatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMOBlooms(on: root)
        addCMOStems(on: root)
        addCMOLeaves(on: root)
        addCMOBees(on: root)
        addCMODew(on: root)
        addCMOGrass(on: root)
        addCMOButterfly(on: root)
        addCMOStone(on: root)
        addCMOSoil(on: root)
        addCMOCloth(on: root)
        addCMOBase(on: root)
        addCMOShadow(on: root)
        polishSoftIncisorFloatMossCrestMaterials(on: root)
    }

    private static func addCMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIncisorFloatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMOStems(on root: SCNNode) {
        if root.childNode(withName: "htCMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIncisorFloatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIncisorFloatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMOBees(on root: SCNNode) {
        if root.childNode(withName: "htCMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIncisorFloatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMODew(on root: SCNNode) {
        if root.childNode(withName: "htCMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIncisorFloatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIncisorFloatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIncisorFloatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMOStone(on root: SCNNode) {
        if root.childNode(withName: "htCMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIncisorFloatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIncisorFloatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIncisorFloatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMOBase(on root: SCNNode) {
        if root.childNode(withName: "htCMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIncisorFloatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIncisorFloatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIncisorFloatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
