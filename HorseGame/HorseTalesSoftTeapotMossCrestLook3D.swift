import SceneKit
import UIKit

/// Soft HT SoftTeapotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeapotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHnaBlooms(on: root)
        addHnaStems(on: root)
        addHnaLeaves(on: root)
        addHnaBees(on: root)
        addHnaDew(on: root)
        addHnaGrass(on: root)
        addHnaButterfly(on: root)
        addHnaStone(on: root)
        addHnaSoil(on: root)
        addHnaCloth(on: root)
        addHnaBase(on: root)
        addHnaShadow(on: root)
        polishSoftTeapotMossCrestMaterials(on: root)
    }

    private static func addHnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeapotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHnaStems(on root: SCNNode) {
        if root.childNode(withName: "htHnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeapotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeapotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHnaBees(on root: SCNNode) {
        if root.childNode(withName: "htHnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeapotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHnaDew(on root: SCNNode) {
        if root.childNode(withName: "htHnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeapotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htHnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeapotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeapotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHnaStone(on root: SCNNode) {
        if root.childNode(withName: "htHnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeapotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htHnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeapotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htHnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeapotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHnaBase(on root: SCNNode) {
        if root.childNode(withName: "htHnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeapotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htHnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeapotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeapotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
