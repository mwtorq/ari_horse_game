import SceneKit
import UIKit

/// Soft HT SoftTherapyBootKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTherapyBootKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHYBlooms(on: root)
        addCHYStems(on: root)
        addCHYLeaves(on: root)
        addCHYBees(on: root)
        addCHYDew(on: root)
        addCHYGrass(on: root)
        addCHYButterfly(on: root)
        addCHYStone(on: root)
        addCHYSoil(on: root)
        addCHYCloth(on: root)
        addCHYBase(on: root)
        addCHYShadow(on: root)
        polishSoftTherapyBootKitMossCrestMaterials(on: root)
    }

    private static func addCHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTherapyBootKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHYStems(on root: SCNNode) {
        if root.childNode(withName: "htCHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTherapyBootKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTherapyBootKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHYBees(on root: SCNNode) {
        if root.childNode(withName: "htCHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTherapyBootKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHYDew(on root: SCNNode) {
        if root.childNode(withName: "htCHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTherapyBootKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTherapyBootKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTherapyBootKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHYStone(on root: SCNNode) {
        if root.childNode(withName: "htCHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTherapyBootKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTherapyBootKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTherapyBootKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHYBase(on root: SCNNode) {
        if root.childNode(withName: "htCHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTherapyBootKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTherapyBootKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTherapyBootKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
