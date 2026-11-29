import SceneKit
import UIKit

/// Soft HT SoftPennantYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVABlooms(on: root)
        addIVAStems(on: root)
        addIVALeaves(on: root)
        addIVABees(on: root)
        addIVADew(on: root)
        addIVAGrass(on: root)
        addIVAButterfly(on: root)
        addIVAStone(on: root)
        addIVASoil(on: root)
        addIVACloth(on: root)
        addIVABase(on: root)
        addIVAShadow(on: root)
        polishSoftPennantYellowMossCrestMaterials(on: root)
    }

    private static func addIVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVAStems(on root: SCNNode) {
        if root.childNode(withName: "htIVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVABees(on root: SCNNode) {
        if root.childNode(withName: "htIVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVADew(on root: SCNNode) {
        if root.childNode(withName: "htIVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVAStone(on root: SCNNode) {
        if root.childNode(withName: "htIVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVASoil(on root: SCNNode) {
        if root.childNode(withName: "htIVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVACloth(on root: SCNNode) {
        if root.childNode(withName: "htIVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVABase(on root: SCNNode) {
        if root.childNode(withName: "htIVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
