import SceneKit
import UIKit

/// Soft HT SoftCogginsKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCogginsKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLABlooms(on: root)
        addCLAStems(on: root)
        addCLALeaves(on: root)
        addCLABees(on: root)
        addCLADew(on: root)
        addCLAGrass(on: root)
        addCLAButterfly(on: root)
        addCLAStone(on: root)
        addCLASoil(on: root)
        addCLACloth(on: root)
        addCLABase(on: root)
        addCLAShadow(on: root)
        polishSoftCogginsKitMossCrestMaterials(on: root)
    }

    private static func addCLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCogginsKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLAStems(on root: SCNNode) {
        if root.childNode(withName: "htCLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCogginsKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCogginsKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLABees(on root: SCNNode) {
        if root.childNode(withName: "htCLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCogginsKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLADew(on root: SCNNode) {
        if root.childNode(withName: "htCLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCogginsKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCogginsKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCogginsKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLAStone(on root: SCNNode) {
        if root.childNode(withName: "htCLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCogginsKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLASoil(on root: SCNNode) {
        if root.childNode(withName: "htCLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCogginsKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLACloth(on root: SCNNode) {
        if root.childNode(withName: "htCLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCogginsKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLABase(on root: SCNNode) {
        if root.childNode(withName: "htCLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCogginsKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCogginsKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCogginsKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
