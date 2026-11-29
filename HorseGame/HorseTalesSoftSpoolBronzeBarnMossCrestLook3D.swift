import SceneKit
import UIKit

/// Soft HT SoftSpoolBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBABlooms(on: root)
        addKBAStems(on: root)
        addKBALeaves(on: root)
        addKBABees(on: root)
        addKBADew(on: root)
        addKBAGrass(on: root)
        addKBAButterfly(on: root)
        addKBAStone(on: root)
        addKBASoil(on: root)
        addKBACloth(on: root)
        addKBABase(on: root)
        addKBAShadow(on: root)
        polishSoftSpoolBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBAStems(on root: SCNNode) {
        if root.childNode(withName: "htKBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBABees(on root: SCNNode) {
        if root.childNode(withName: "htKBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBADew(on root: SCNNode) {
        if root.childNode(withName: "htKBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBAStone(on root: SCNNode) {
        if root.childNode(withName: "htKBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBASoil(on root: SCNNode) {
        if root.childNode(withName: "htKBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBACloth(on root: SCNNode) {
        if root.childNode(withName: "htKBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBABase(on root: SCNNode) {
        if root.childNode(withName: "htKBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
