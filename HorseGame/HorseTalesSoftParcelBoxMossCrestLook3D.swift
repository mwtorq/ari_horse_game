import SceneKit
import UIKit

/// Soft HT SoftParcelBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParcelBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUABlooms(on: root)
        addDUAStems(on: root)
        addDUALeaves(on: root)
        addDUABees(on: root)
        addDUADew(on: root)
        addDUAGrass(on: root)
        addDUAButterfly(on: root)
        addDUAStone(on: root)
        addDUASoil(on: root)
        addDUACloth(on: root)
        addDUABase(on: root)
        addDUAShadow(on: root)
        polishSoftParcelBoxMossCrestMaterials(on: root)
    }

    private static func addDUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softParcelBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUAStems(on root: SCNNode) {
        if root.childNode(withName: "htDUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softParcelBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softParcelBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUABees(on root: SCNNode) {
        if root.childNode(withName: "htDUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softParcelBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUADew(on root: SCNNode) {
        if root.childNode(withName: "htDUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softParcelBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softParcelBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softParcelBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUAStone(on root: SCNNode) {
        if root.childNode(withName: "htDUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softParcelBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUASoil(on root: SCNNode) {
        if root.childNode(withName: "htDUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParcelBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUACloth(on root: SCNNode) {
        if root.childNode(withName: "htDUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParcelBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUABase(on root: SCNNode) {
        if root.childNode(withName: "htDUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParcelBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParcelBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParcelBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
